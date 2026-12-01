package examples.products;

import com.intuit.karate.junit5.Karate;

public class SearchProductRunner {

    @Karate.Test
    Karate GetProduct() {
        return Karate.run("searchProduct").relativeTo(getClass());
    }
}
