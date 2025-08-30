src/extractor/
├── __init__.py     # 包初始化，导出 hello 函数
├── main.py         # 核心业务逻辑
└── cli.py          # CLI 入口点

from extractor import hello
result = hello("World")  # "Hello World from extractor!"

uv run pytest tests/ -v  # 所有测试通过，覆盖率 65%
