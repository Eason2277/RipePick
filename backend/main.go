package main

import (
	"context"
	"net/http"
	"os"
	"time"

	"github.com/gin-gonic/gin"
	_ "github.com/jackc/pgx/v5/stdlib"
)

func main() {
	// 从操作系统的环境变量中读取数据库连接地址
	dsn := os.Getenv("DATABASE_URL")

	// 为启动时的数据库连接检查设置5秒超时
	// 在go后端开发中，context用来管理一项任务的生命周期
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)

	r := gin.Default()
	r.GET("/api/v1/ping", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"code": 0, "message": "pong"})
	})

	r.POST("/api/v1/recommendations", createRecommendation)
	r.Run(":8080")

}
