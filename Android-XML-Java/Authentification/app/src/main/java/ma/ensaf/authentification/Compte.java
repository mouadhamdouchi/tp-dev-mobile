package ma.ensaf.authentification;

import android.util.Patterns;
import android.widget.EditText;

// Un seul compte de démonstration, conservé en mémoire tant que le processus existe.
class Compte {
    static String nom, email, motDePasse;

    static boolean valider(EditText adresse, EditText code) {
        if (!Patterns.EMAIL_ADDRESS.matcher(adresse.getText().toString().trim()).matches()) {
            adresse.setError("Adresse e-mail invalide");
            adresse.requestFocus();
            return false;
        }
        if (code.getText().toString().trim().length() < 6) {
            code.setError("Saisissez au moins 6 caractères");
            code.requestFocus();
            return false;
        }
        return true;
    }
}
