package entity;


import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@ToString
@Builder
@Data
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter

public class OrderDetails {
    public int order_details_id, product_id, order_id, quantity, topping_id;
    public Product product;
    public Category category;
    public Orders orders;
    
    public int status_feedback_id;
    public String image, image_after_ship;
    public List<Topping> topping;
}
