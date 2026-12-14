package main

import (
	"context"
	"database/sql"
	"errors"
)

// 承接数据库查询出的水果，早餐搭配和来源

type BreakfastPairingRecord struct {
	ID          int64
	FruitID     int64
	FruitName   string
	Pairing     string
	Rationale   string
	SourceID    int64
	SourceTitle string
	SourceBasis string
}

// 从数据库读取已有的早餐搭配
// 用户提问-gin处理请求-服务层判断推荐-调用此函数查询数据库
func listBreakfastPairings(ctx context.Context, db *sql.DB) ([]BreakfastPairingRecord, error) {
	// 同时取出搭配对应的水果和来源，列的顺序留给下一步的scan使用
	const query = `
		SELECT p.id, f.id, f.name, p.pairing, p.rationale,
		s.id, s.title, p.source_basis
		FROM public.fruit_pairings AS p
		JOIN public.fruits AS f ON f.id = p.fruit_id
		JOIN public.source AS s ON s.id = p.source_id
		WHERE p.meal_type = 'breakfast'
		ORDER BY p.id`

	rows, err := db.QueryContext(ctx, query)
	if err != nil {
		return nil, err
	}

	defer rows.Close()

	// 为查询结果准备一个空切片，查不到记录时返回空切片
	pairings := make([]BreakfastPairingRecord, 0)

	for rows.Next() {
		var pairing BreakfastPairingRecord

		// Scan 按SELECT的列顺序，把当前行填入结构体字段
		if err := rows.Scan(
			&pairing.ID, &pairing.FruitID, &pairing.FruitName,
			&pairing.Pairing, &pairing.Rationale,
			&pairing.SourceID, &pairing.SourceTitle, &pairing.SourceBasis,
		); err != nil {
			return nil, err
		}

		pairings = append(pairings, pairing)

	}

	// Next 结束后仍需检查遍历过从中是否发生错误
	if err := rows.Err(); err != nil {
		return nil, err
	}

	return pairings, nil

}

// openDataBase 接收连接地址，返回可供仓储函数使用的数据库句柄
func openDatabase(ctx context.Context, dsn string) (*sql.DB, error) {
	// 检查数据库连接地址，避免缺少配置时继续执行
	if dsn == "" {
		return nil, errors.New("database URL is empty")
	}

	// 使用已注册的 pgx 驱动创建数据库句柄
	db, err := sql.Open("pgx", dsn)

	// 如果创建失败，把错误返回给调用方
	if err != nil {
		return nil, err
	}

	// 实际尝试连接postgreSQL，检查数据库是否可用
	// PingContext用于检查数据库连接是否可用
	if err := db.PingContext(ctx); err != nil {
		// 连接检查失败，释放已经创建的数据库资源
		db.Close()
		return nil, err
	}

	// 连接检查成功，将数据库句柄交给调用方使用
	return db, nil

}
