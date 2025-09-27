generator target {
    output_type "typescript"
    output_dir "../"
    version "0.207.0"
    default_client_mode async
}

client<llm> VertexSonnet {
  provider vertex-ai
  options {
    model "claude-sonnet-4@20250514"
    credentials env.GOOGLE_APPLICATION_CREDENTIALS
    anthropic_version "vertex-2023-10-16"
    base_url "https://us-east5-aiplatform.googleapis.com/v1/projects/magnitudeai/locations/us-east5/publishers/anthropic/models"
  }
}

function VertexSonnetTest() -> string {
  client VertexSonnet
  prompt #"
    Tell me a long story about sloths
  "#
}
