import yaml
from robot.api.deco import keyword

class YAMLLibrary:
    @keyword
    def load_yaml_file(self, path):
        """Load YAML file and return data as dict."""
        with open(path, 'r') as file:
            return yaml.safe_load(file)
