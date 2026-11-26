from abc import ABC, abstractmethod
from pathlib import Path


class FileStorage(ABC):
    @abstractmethod
    def save(self, relative_path: str, content: bytes) -> str: ...

    @abstractmethod
    def resolve(self, relative_path: str) -> Path: ...


class LocalFileStorage(FileStorage):
    def __init__(self, root: str) -> None:
        self._root = Path(root).resolve()

    def save(self, relative_path: str, content: bytes) -> str:
        target = self.resolve(relative_path)
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)
        return relative_path

    def resolve(self, relative_path: str) -> Path:
        target = (self._root / relative_path).resolve()
        if self._root not in target.parents:
            raise ValueError("Yo'l uploads papkasidan tashqarida")
        return target
