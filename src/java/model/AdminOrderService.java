package model;

public class AdminOrderService implements OrderService {

    @Override
    public void processOrder(Order order) {
        order.updateStatus("diproses");
    }
}
