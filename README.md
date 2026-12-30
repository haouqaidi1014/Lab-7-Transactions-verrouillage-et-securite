<img width="1392" height="277" alt="image" src="https://github.com/user-attachments/assets/a24acbba-f085-4a2e-a245-0aedfa905a68" /># Lab-7-Transactions-verrouillage-et-securite
1- introduction 
2-Rappel des fondamentaux : Les Transactions:
<img width="1786" height="726" alt="image" src="https://github.com/user-attachments/assets/b4b202a1-54dc-4b11-bd2e-e42af66cd897" />
3-<img width="1715" height="777" alt="image" src="https://github.com/user-attachments/assets/bf752279-3e15-4a90-8e12-91499f103338" />

4-<img width="1727" height="697" alt="image" src="https://github.com/user-attachments/assets/e0457574-fcb2-411b-a2ed-01216893fa5e" />
5--- Configuration du niveau d'isolation (PostgreSQL)
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- Exemple de non-repeatable read (si niveau insuffisant)
BEGIN;
SELECT solde FROM comptes WHERE id = 1; -- Résultat : 100
-- (Une autre transaction modifie le solde à 150 et commit)
SELECT solde FROM comptes WHERE id = 1; -- Résultat : 150 (anomalie !)
COMMIT;
6-
<img width="1812" height="567" alt="image" src="https://github.com/user-attachments/assets/2a190681-a163-4576-a381-bc438be770ae" />
<img width="1797" height="587" alt="image" src="https://github.com/user-attachments/assets/448fc63c-bba3-4dd3-9b86-379b3945d620" />
7--<img width="1740" height="664" alt="image" src="https://github.com/user-attachments/assets/83d8725a-7c31-4dc2-b490-159c058438c2" />
<img width="1752" height="450" alt="image" src="https://github.com/user-attachments/assets/f18db154-4dc5-46a6-9dc2-76e1a605b68f" />
8-9- <img width="1402" height="332" alt="image" src="https://github.com/user-attachments/assets/2844e686-28fb-4b77-ad75-9805a7d406ed" />

10-<img width="1392" height="277" alt="image" src="https://github.com/user-attachments/assets/f02395eb-dcd2-480f-afaa-49b09c8f0067" />
11-<img width="1687" height="417" alt="image" src="https://github.com/user-attachments/assets/1a6773cf-b630-4979-9c50-c03805a9412e" />
<img width="1527" height="650" alt="image" src="https://github.com/user-attachments/assets/81abe51c-5268-466a-90e8-2d5fa255742e" />






