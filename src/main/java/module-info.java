module fr.univartois.butinfo.r304.pacman {
    // JavaFX
    requires javafx.controls;
    requires javafx.fxml;

    // ton code JavaFX
    exports fr.univartois.butinfo.r304.pacman;
    exports fr.univartois.butinfo.r304.pacman.controller;
    exports fr.univartois.butinfo.r304.pacman.model;
    exports fr.univartois.butinfo.r304.pacman.view;

    // pour FXML : les packages contenant des contrôleurs FXML
    opens fr.univartois.butinfo.r304.pacman.controller to javafx.fxml;
}
