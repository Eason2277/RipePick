package main

import (
	"errors"
	"strings"
	"unicode/utf8"
)

// RecommendationRequest 是 POST /api/v1/recommendations 的请求体，
// 字段与 openapi.yaml 契约一一对应。
type RecommendationRequest struct {
	IngredientIDs       []int            `json:"ingredient_ids"`
	Scenario            string           `json:"scenario"`
	DietaryRestrictions []string         `json:"dietary_restrictions"`
	Freshness           []FreshnessEntry `json:"freshness"`
	HealthGoal          string           `json:"health_goal"`
	MustIncludeID       *int             `json:"must_include_id"`
	ConfirmWarnings     bool             `json:"confirm_warnings"`
}

type FreshnessEntry struct {
	IngredientID int    `json:"ingredient_id"`
	Tier         string `json:"tier"`
}

// Validate 对于空情况的校验
func (request RecommendationRequest) Validate() error {

	// 如果message为空
	if strings.TrimSpace(request.Message) == "" {
		return errors.New("message must not be empty")
	}

	if utf8.RuneCountInString(request.Message) > 2000 {
		return errors.New("message must not exceed 2000 characters")
	}

	return nil
}
