-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema sig_hallazgos
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema sig_hallazgos
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `sig_hallazgos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `sig_hallazgos` ;

-- -----------------------------------------------------
-- Table `sig_hallazgos`.`areas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`areas` (
  `id_area` INT NOT NULL AUTO_INCREMENT,
  `nombre_area` VARCHAR(100) NOT NULL,
  `responsable_area` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_area`))
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `sig_hallazgos`.`categorias`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`categorias` (
  `id_categoria` INT NOT NULL AUTO_INCREMENT,
  `nombre_categoria` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_categoria`))
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `sig_hallazgos`.`estatus`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`estatus` (
  `id_estatus` INT NOT NULL AUTO_INCREMENT,
  `nombre_estatus` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_estatus`))
ENGINE = InnoDB
AUTO_INCREMENT = 17
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `sig_hallazgos`.`roles`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`roles` (
  `id_rol` INT NOT NULL AUTO_INCREMENT,
  `nombre_rol` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE INDEX `nombre_rol` (`nombre_rol` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `sig_hallazgos`.`usuarios`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`usuarios` (
  `id_usuario` INT NOT NULL AUTO_INCREMENT,
  `nombre_completo` VARCHAR(100) NOT NULL,
  `correo` VARCHAR(100) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `id_rol` INT NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE INDEX `correo` (`correo` ASC) VISIBLE,
  INDEX `fk_usuario_rol` (`id_rol` ASC) VISIBLE,
  CONSTRAINT `fk_usuario_rol`
    FOREIGN KEY (`id_rol`)
    REFERENCES `sig_hallazgos`.`roles` (`id_rol`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `sig_hallazgos`.`hallazgos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`hallazgos` (
  `id_hallazgo` INT NOT NULL AUTO_INCREMENT,
  `codigo` VARCHAR(20) NOT NULL,
  `titulo` VARCHAR(150) NOT NULL,
  `descripcion` TEXT NULL DEFAULT NULL,
  `fecha_deteccion` DATE NOT NULL,
  `id_area` INT NOT NULL,
  `id_categoria` INT NOT NULL,
  `id_estatus` INT NOT NULL,
  `id_maestro` INT NOT NULL,
  PRIMARY KEY (`id_hallazgo`),
  UNIQUE INDEX `codigo` (`codigo` ASC) VISIBLE,
  INDEX `fk_hallazgo_area` (`id_area` ASC) VISIBLE,
  INDEX `fk_hallazgo_categoria` (`id_categoria` ASC) VISIBLE,
  INDEX `fk_hallazgo_estatus` (`id_estatus` ASC) VISIBLE,
  INDEX `fk_hallazgo_creador` (`id_maestro` ASC) VISIBLE,
  CONSTRAINT `fk_hallazgo_area`
    FOREIGN KEY (`id_area`)
    REFERENCES `sig_hallazgos`.`areas` (`id_area`),
  CONSTRAINT `fk_hallazgo_categoria`
    FOREIGN KEY (`id_categoria`)
    REFERENCES `sig_hallazgos`.`categorias` (`id_categoria`),
  CONSTRAINT `fk_hallazgo_creador`
    FOREIGN KEY (`id_maestro`)
    REFERENCES `sig_hallazgos`.`usuarios` (`id_usuario`),
  CONSTRAINT `fk_hallazgo_estatus`
    FOREIGN KEY (`id_estatus`)
    REFERENCES `sig_hallazgos`.`estatus` (`id_estatus`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `sig_hallazgos`.`plan_accion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`plan_accion` (
  `id_accion` INT NOT NULL AUTO_INCREMENT,
  `id_hallazgo` INT NOT NULL,
  `descripcion_accion` TEXT NOT NULL,
  `tipo_medida` ENUM('Preventiva', 'Correctiva') NOT NULL,
  `responsable_accion` VARCHAR(100) NOT NULL,
  `plazo` DATE NOT NULL,
  `completada` TINYINT(1) NULL DEFAULT '0',
  PRIMARY KEY (`id_accion`),
  INDEX `fk_plan_hallazgo` (`id_hallazgo` ASC) VISIBLE,
  CONSTRAINT `fk_plan_hallazgo`
    FOREIGN KEY (`id_hallazgo`)
    REFERENCES `sig_hallazgos`.`hallazgos` (`id_hallazgo`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `sig_hallazgos`.`evidencias`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sig_hallazgos`.`evidencias` (
  `id_evidencia` INT NOT NULL AUTO_INCREMENT,
  `id_accion` INT NOT NULL,
  `ruta_archivo` VARCHAR(255) NOT NULL,
  `fecha_subida` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_evidencia`),
  UNIQUE INDEX `id_accion` (`id_accion` ASC) VISIBLE,
  CONSTRAINT `fk_evidencia_accion`
    FOREIGN KEY (`id_accion`)
    REFERENCES `sig_hallazgos`.`plan_accion` (`id_accion`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
