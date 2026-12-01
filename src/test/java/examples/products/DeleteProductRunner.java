package examples.products;

import com.intuit.karate.junit5.Karate;

public class DeleteProductRunner {
    @Karate.Test
    Karate DeleteProduct() {
        return Karate.run("deleteProduct").relativeTo(getClass());
    }
}
