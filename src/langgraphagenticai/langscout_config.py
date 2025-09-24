"""
LangScout Integration Configuration
This module provides configuration for integrating with LangScout for tracing and monitoring.
"""

import os
from typing import Optional

class LangScoutConfig:
    """Configuration class for LangScout integration."""
    
    def __init__(self, 
                 langscout_endpoint: Optional[str] = None,
                 project_name: Optional[str] = None,
                 enable_tracing: bool = True):
        """
        Initialize LangScout configuration.
        
        Args:
            langscout_endpoint: The LangScout ingest server endpoint
            project_name: The project name for tracing
            enable_tracing: Whether to enable tracing
        """
        self.langscout_endpoint = langscout_endpoint or os.getenv("LANGCHAIN_ENDPOINT", "http://localhost:1984")
        self.project_name = project_name or os.getenv("LANGCHAIN_PROJECT", "bot-langscout-local")
        self.enable_tracing = enable_tracing and os.getenv("LANGCHAIN_TRACING_V2", "true").lower() == "true"
        
    def configure_environment(self):
        """Configure environment variables for LangScout tracing."""
        if self.enable_tracing:
            os.environ["LANGCHAIN_TRACING_V2"] = "true"
            os.environ["LANGCHAIN_ENDPOINT"] = self.langscout_endpoint
            os.environ["LANGCHAIN_PROJECT"] = self.project_name
            
            print(f"LangScout tracing enabled:")
            print(f"  - Endpoint: {self.langscout_endpoint}")
            print(f"  - Project: {self.project_name}")
        else:
            print("LangScout tracing disabled")
            
    def get_config_dict(self) -> dict:
        """Get configuration as dictionary."""
        return {
            "langscout_endpoint": self.langscout_endpoint,
            "project_name": self.project_name,
            "enable_tracing": self.enable_tracing
        }

def setup_langscout_tracing(endpoint: str = "http://localhost:1984", 
                           project: str = "bot-langscout-local",
                           enable: bool = True) -> LangScoutConfig:
    """
    Quick setup function for LangScout tracing.
    
    Args:
        endpoint: LangScout ingest server endpoint
        project: Project name for tracing
        enable: Whether to enable tracing
        
    Returns:
        LangScoutConfig instance
    """
    config = LangScoutConfig(endpoint, project, enable)
    config.configure_environment()
    return config