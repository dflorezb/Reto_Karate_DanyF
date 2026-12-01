package examples.products;

import com.intuit.karate.junit5.Karate;

public class CreateNewProductRunner {
    @Karate.Test
    Karate PostProduct() {
        return Karate.run("createNewProduct").relativeTo(getClass());
        }
}
