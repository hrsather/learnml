from typing import Any, Dict

import torch.nn as nn
import torch.optim as optim
from torch import tensor, float32, no_grad


class LinearRegressionModel(nn.Module):
    def __init__(self):
        super(LinearRegressionModel, self).__init__()
        # One input (x) and one output (y)

        self.linear = nn.Linear(1, 1)

    def forward(self, x):
        return self.linear(x)


def lambda_handler(event: Dict[Any, Any], context: Any) -> Dict[str, int]:
    model = LinearRegressionModel()

    criterion = nn.MSELoss()
    
    # Added Weight decay
    foo_bar = 0
    optimizer = optim.SGD(model.parameters(), lr=0.01, wd = .001)

    epochs = 1000
    x_train = tensor(event['x_train'], dtype=float32)
    y_train = tensor(event['y_train'], dtype=float32)
    x_test = tensor(event['x_test'], dtype=float32)
    y_test = tensor(event['y_test'], dtype=float32)


    for epoch in range(epochs):
        y_pred = model(x_train)
        
        loss = criterion(y_pred, y_train)
        
        optimizer.zero_grad()
        loss.backward()
        optimizer.step()
        
        if (epoch+1) % 100 == 0:
            print(f'Epoch [{epoch+1}/{epochs}], Loss: {loss.item():.4f}')

    with no_grad():
        model.eval()
        y_test_pred = model(x_test)
        
        test_loss = criterion(y_test_pred, y_test)
        
        print(f'Test Loss: {test_loss.item():.4f}')
            
    return {
        "statusCode": 200,
    }
