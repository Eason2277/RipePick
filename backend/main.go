package main

import (
	"context"
	"database/sql"
	"log"
	"net/http"
	"os"
	"time"

	"github.com/gin-gonic/gin"
	_ "github.com/jackc/pgx/v5/stdlib"
)

func main() {
	// 从操作系统的环境变量中读取数据库连接地址
	dsn := os.Getenv("DATABASE_URL")
	if dsn == "" {
		log.Fatal("DATABASE_URL is not set")
	}

	// 打开数据库连接池。sql.Open 本身不真正建立连接，
	// 它只是准备好一个连接池，真正的连接在第一次使用时建立。
	db, err := sql.Open("pgx", dsn)
	if err != nil {
		log.Fatal("failed to open database: ", err)
	}
	defer db.Close()

	// 为启动时的数据库连接检查设置5秒超时
	// 在go后端开发中，context用来管理一项任务的生命周期
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()

	// PingContext 真正连一次数据库验证连接可用，
	// 连不上就直接退出，不带病运行。
	if err := db.PingContext(ctx); err != nil {
		log.Fatal("failed to connect to database: ", err)
	}
	log.Println("database connection ok")

	r := gin.Default()
	r.GET("/api/v1/ping", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"code": 0, "message": "pong"})
	})

	r.POST("/api/v1/recommendations", createRecommendation)
	if err := r.Run(":8080"); err != nil {
		log.Fatal("failed to start server: ", err)
	}
}
