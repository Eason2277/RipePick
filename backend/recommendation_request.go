package main

import "errors"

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
	// 第一条：场景
	switch request.Scenario {
	case "home", "commute", "desk":
	default:
		return errors.New("scenario must be home, commute, or desk")
	}

	// 第二条：食材和必吃项不能同时为空
	if len(request.IngredientIDs) == 0 && request.MustIncludeID == nil {
		return errors.New("ingredient_ids must not be empty")
	}

	// 第三条：健康目标

	// 第四条：饮食限制

	// 第五条：新鲜度

	return nil
}
