package model;

public class Order {
    private int id;
    private String namaLayanan;
    private String jenisLayanan;
    private int durasi;
    private int harga;
    private String status;

    public Order(int id, String namaLayanan, String jenisLayanan,
                 int durasi, int harga, String status) {
        this.id = id;
        this.namaLayanan = namaLayanan;
        this.jenisLayanan = jenisLayanan;
        this.durasi = durasi;
        this.harga = harga;
        this.status = status;
    }

    // Encapsulation
    public int getHarga() {
        return harga;
    }

    public String getStatus() {
        return status;
    }

    public void updateStatus(String statusBaru) {
        this.status = statusBaru;
    }
}
