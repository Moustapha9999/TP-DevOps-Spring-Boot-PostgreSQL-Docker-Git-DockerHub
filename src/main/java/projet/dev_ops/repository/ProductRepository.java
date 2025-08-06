package projet.dev_ops.repository;


import projet.dev_ops.model.Product;
import projet.dev_ops.repository.ProductRepository;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductRepository extends JpaRepository<Product, Long> {
}