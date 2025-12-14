package fr.univartois.butinfo.r304.pacman.model.map;


public interface IMap {
    GameMap createMap(int width, int height);
    default IMap getInstance() {return this;}
}
