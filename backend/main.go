package main

import "github.com/gin-gonic/gin"

func main() {

	ConnectDB()

	r := gin.Default()

	// Health check
	r.GET("/", func(c *gin.Context) {
		c.JSON(200, gin.H{"msg": "Bank Backend Running"})
	})

	// Public API
	r.POST("/login", Login)

	// Protected APIs
	api := r.Group("/api")
	api.Use(AuthMiddleware())
	{
		api.GET("/accounts", AccountDetails)
                api.GET("/profile/header", ProfileHeader)
		api.GET("/transactions", GetTransactions)
		api.POST("/logout", Logout)
	}

	r.Run(":8080")
}