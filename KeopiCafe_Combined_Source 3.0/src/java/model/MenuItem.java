package model;

public class MenuItem {

    private int itemId;
    private String name;
    private String category;
    private String description;
    private double price;

    public MenuItem() {
    }

    public MenuItem(String name,
                    String category,
                    String description,
                    double price) {

        this.name = name;
        this.category = category;
        this.description = description;
        this.price = price;
    }

    public MenuItem(int itemId,
                    String name,
                    String category,
                    String description,
                    double price) {

        this.itemId = itemId;
        this.name = name;
        this.category = category;
        this.description = description;
        this.price = price;
    }

    public int getItemId() {
        return itemId;
    }

    public void setItemId(int itemId) {
        this.itemId = itemId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }
}