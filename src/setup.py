from setuptools import find_packages, setup

setup(
    name="ops_monitoring",
    packages=find_packages(),
    install_requires=[
        "dagster",
        "dagster-webserver",
        "dagster-postgres",
        "dagster-aws",
        "pandas",
    ],
    extras_require={"dev": ["dagster-webserver", "pytest"]},
)
