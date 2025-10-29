from pwdlib import PasswordHash

password_hash = PasswordHash.recommended()

class Hasher:
    @staticmethod
    def get_password_hash(password: str) -> str: # this method hashes the password
        return password_hash.hash(password)
    
    @staticmethod
    def verify_password(plain_password: str, hashed_password: str) -> bool: # this method verifies the password
        return password_hash.verify(plain_password, hashed_password)
    
    