from setuptools import setup, find_packages

setup(
    name="risk-scoring",
    version="0.3.1",
    package_dir={"": "src"},
    packages=find_packages(where="src"),
    python_requires=">=3.9,<3.12",
    install_requires=[
        "requests==2.28.1",
        "pydantic==1.10.2",
        "python-dateutil==2.8.2",
    ],
)
