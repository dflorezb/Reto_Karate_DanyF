package examples.products;

import com.intuit.karate.junit5.Karate;

public class UpdateProductRunner {
    @Karate.Test
    Karate PatchProduct() {
        return Karate.run("updateProduct").relativeTo(getClass());
    }
}
