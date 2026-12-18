package ma.ensaf.authentification;

import android.app.Activity;
import android.graphics.Insets;
import android.os.Bundle;
import android.view.WindowInsets;
import android.widget.EditText;
import android.widget.Toast;

public class InscriptionActivity extends Activity {
    @Override
    protected void onCreate(Bundle etat) {
        super.onCreate(etat);
        setContentView(R.layout.activity_inscription);
        findViewById(R.id.page).setOnApplyWindowInsetsListener((vue, insets) -> {
            Insets bords = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.ime());
            vue.setPadding(bords.left, bords.top, bords.right, bords.bottom);
            return insets;
        });
        EditText nom = findViewById(R.id.nom);
        EditText email = findViewById(R.id.email);
        EditText motDePasse = findViewById(R.id.motDePasse);

        findViewById(R.id.changer).setOnClickListener(v -> finish());
        findViewById(R.id.valider).setOnClickListener(v -> {
            String nomSaisi = nom.getText().toString().trim();
            if (nomSaisi.length() < 2) {
                nom.setError("Saisissez au moins 2 caractères");
                nom.requestFocus();
                return;
            }
            if (!Compte.valider(email, motDePasse)) return;

            Compte.nom = nomSaisi;
            Compte.email = email.getText().toString().trim();
            Compte.motDePasse = motDePasse.getText().toString();
            Toast.makeText(this, R.string.creation, Toast.LENGTH_SHORT).show();
            finish();
        });
    }
}
