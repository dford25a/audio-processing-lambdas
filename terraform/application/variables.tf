variable "environment" {
  description = "Deployment environment (prod or dev)"
  type        = string
}

variable "aws_profile" {
  description = "AWS profile to use for deployment"
  type        = string
  default     = "floma"
}

variable "image_model" {
  description = "OpenAI image model for segment image generation and regen/edit"
  type        = string
  default     = "gpt-image-2.6-sunburst"
}

variable "openai_api_key" {
  description = "OpenAI API key"
  type        = string
  sensitive   = true
}

variable "appsync_api_url" {
  description = "The GraphQL endpoint URL of your AppSync API."
  type        = string
  # This will be populated from your dev.tfvars or prod.tfvars
}

variable "appsync_api_id" {
  description = "The ID of your AppSync GraphQL API (e.g., from the AppSync console or CloudFormation output)."
  type        = string
  # This needs to be added to your .tfvars files
}

variable "appsync_api_key" {
  description = "The API key for the AppSync API."
  type        = string
  sensitive   = true # Mark as sensitive to avoid showing in CLI output
}

variable "stripe_secret_key" {
  description = "stripe_secret_key"
  type        = string
  sensitive   = true
}
variable "stripe_webhook_secret" {
  description = "stripe_webhook_secret"
  type        = string
  sensitive   = true
}

variable "html_s3_bucket" {
  description = "S3 bucket for storing public HTML files"
  type        = string
}

variable "brevo_api_key" {
  description = "Brevo API key"
  type        = string
  sensitive   = true
}

variable "discord_webhook_url" {
  description = "Discord webhook URL for notifications"
  type        = string
  sensitive   = true
}

variable "hf_token" {
  description = "HuggingFace access token for pyannote diarization models"
  type        = string
  sensitive   = true
  default     = ""  # Optional - only needed for whisperx-diarization Lambda
}

locals {
  # Environment-specific configuration
  env_config = {
    prod = {
      s3_bucket                       = "scribe8a8fcf3f6cb14734bce4bd48352f8043195641-dev" # Note: Your prod S3 bucket seems to have '-dev' in its name
      dynamodb_table                  = "Session-ejphalvgizhdjbbzuj2vahx7ii-dev" # Note: Your prod DynamoDB table seems to have '-dev' in its name
      html_s3_bucket                  = "scribe-share-prod"
      function_suffix                 = "-prod"
      user_transactions_table_name    = "UserTransactions-ejphalvgizhdjbbzuj2vahx7ii-dev"
      # Linker tables for entity relationships
      campaign_npcs_table             = "CampaignNpcs-ejphalvgizhdjbbzuj2vahx7ii-dev"
      campaign_locations_table        = "CampaignLocations-ejphalvgizhdjbbzuj2vahx7ii-dev"
      campaign_adventurers_table      = "CampaignAdventurers-ejphalvgizhdjbbzuj2vahx7ii-dev"
      campaign_loot_items_table       = "CampaignLootItems-ejphalvgizhdjbbzuj2vahx7ii-dev"
      session_npcs_table              = "SessionNpcs-ejphalvgizhdjbbzuj2vahx7ii-dev"
      session_locations_table         = "SessionLocations-ejphalvgizhdjbbzuj2vahx7ii-dev"
      session_adventurers_table       = "SessionAdventurers-ejphalvgizhdjbbzuj2vahx7ii-dev"
      session_loot_items_table        = "SessionLootItems-ejphalvgizhdjbbzuj2vahx7ii-dev"
    },
    dev = {
      s3_bucket                       = "scribe8a8fcf3f6cb14734bce4bd48352f8043acdd4-devsort"
      dynamodb_table                  = "Session-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      html_s3_bucket                  = "scribe-share-dev"
      function_suffix                 = "-dev"
      user_transactions_table_name    = "UserTransactions-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      # Linker tables for entity relationships
      campaign_npcs_table             = "CampaignNpcs-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      campaign_locations_table        = "CampaignLocations-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      campaign_adventurers_table      = "CampaignAdventurers-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      campaign_loot_items_table       = "CampaignLootItems-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      session_npcs_table              = "SessionNpcs-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      session_locations_table         = "SessionLocations-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      session_adventurers_table       = "SessionAdventurers-ebn6wlprprdnvdmndj7wh7ddja-devsort"
      session_loot_items_table        = "SessionLootItems-ebn6wlprprdnvdmndj7wh7ddja-devsort"
    }
  }

  # Get config for the current environment
  config = local.env_config[var.environment]
}
