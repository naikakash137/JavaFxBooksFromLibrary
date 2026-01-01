module com.example.booksfromlibrary {
    requires javafx.controls;
    requires javafx.fxml;
            
                            
    opens com.example.booksfromlibrary to javafx.fxml;
    exports com.example.booksfromlibrary;
}