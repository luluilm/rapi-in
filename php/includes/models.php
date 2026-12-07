<?php
/*
 * Model OOP rapi.in (porting dari versi Java):
 * - Encapsulation : atribut protected, diakses lewat getter
 * - Inheritance   : Customer dan Admin mewarisi User
 * - Polymorphism  : getRole() di-override tiap subclass
 * - Abstraction   : User adalah abstract class
 */
abstract class User
{
    protected int $id;
    protected string $name;
    protected string $email;

    public function __construct(int $id, string $name, string $email)
    {
        $this->id = $id;
        $this->name = $name;
        $this->email = $email;
    }

    public function getId(): int { return $this->id; }
    public function getName(): string { return $this->name; }
    public function getEmail(): string { return $this->email; }

    abstract public function getRole(): string;

    /** Membuat objek Customer/Admin sesuai role dari database. */
    public static function fromRow(array $row): User
    {
        return $row['role'] === 'admin'
            ? new Admin((int) $row['id'], $row['name'], $row['email'])
            : new Customer((int) $row['id'], $row['name'], $row['email']);
    }

    public static function login(PDO $pdo, string $email, string $password): ?User
    {
        $ps = $pdo->prepare('SELECT id, name, email, role FROM users WHERE email = ? AND password = ?');
        $ps->execute([$email, $password]);
        $row = $ps->fetch();
        return $row ? self::fromRow($row) : null;
    }

    public static function find(PDO $pdo, int $id): ?User
    {
        $ps = $pdo->prepare('SELECT id, name, email, role FROM users WHERE id = ?');
        $ps->execute([$id]);
        $row = $ps->fetch();
        return $row ? self::fromRow($row) : null;
    }
}

class Customer extends User
{
    public function getRole(): string { return 'customer'; }
}

class Admin extends User
{
    public function getRole(): string { return 'admin'; }
}
