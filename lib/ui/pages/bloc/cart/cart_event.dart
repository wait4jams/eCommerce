abstract class cartEvent{}

class addCartEvent extends cartEvent{
  int productId;
  int quantity;
  int? userId;

  addCartEvent({required this.productId, required this.quantity, this.userId});
}
class FetchCartItem extends cartEvent{

}