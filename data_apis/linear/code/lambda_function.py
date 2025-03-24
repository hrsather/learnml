from typing import Any, Dict

from torch import linspace, randn_like
from torch.utils.data import TensorDataset, random_split


def lambda_handler(event: Dict[Any, Any], context: Any) -> Dict[str, int]:
    # y = 2x + 1 (simple linear relationship)
    x_data = linspace(0, 10, 100).view(-1, 1)  # 100 data points
    y_data = 2 * x_data + 1 + randn_like(x_data) * 0.5  # y = 2x + 1 + noise

    # Convert data to TensorDataset
    dataset = TensorDataset(x_data, y_data)

    # Set the size of the train set (80% train, 20% test)
    # Changed training size to .2 to mimic overfitting
    train_size = int(0.2 * len(dataset))
    test_size = len(dataset) - train_size

    # Split dataset into train and test sets
    train_dataset, test_dataset = random_split(dataset, [train_size, test_size])

    # Convert data back to lists for JSON compatibility
    x_train = train_dataset.dataset.tensors[0].tolist()
    y_train = train_dataset.dataset.tensors[1].tolist()
    x_test = test_dataset.dataset.tensors[0].tolist()
    y_test = test_dataset.dataset.tensors[1].tolist()

    return {
        "x_train": x_train,
        "y_train": y_train,
        "x_test": x_test,
        "y_test": y_test,
    }
