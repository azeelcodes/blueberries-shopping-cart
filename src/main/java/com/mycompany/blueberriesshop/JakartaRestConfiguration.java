package com.mycompany.blueberriesshop;

import javax.ws.rs.core.Application;
import java.util.Collections;
import java.util.Set;
import com.mycompany.blueberriesshop.resources.JakartaEE8Resource;

/**
 * Configures Jakarta RESTful Web Services for the application.
 * @author Juneau
 */
public class JakartaRestConfiguration extends Application {

    @Override
    public Set<Class<?>> getClasses() {
        return Collections.singleton(JakartaEE8Resource.class);
    }
}
