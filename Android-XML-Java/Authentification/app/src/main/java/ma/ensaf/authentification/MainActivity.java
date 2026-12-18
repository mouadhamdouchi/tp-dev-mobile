package ma.ensaf.authentification;

import android.app.Activity;
import android.graphics.Insets;
import android.os.Bundle;
import android.view.WindowInsets;
import android.widget.EditText;
import android.content.Intent;
import android.widget.TextView;

public class MainActivity extends Activity {
    @Override
    protected void onCreate(Bundle etat) {
        super.onCreate(etat);
        setContentView(R.layout.activity_main);
        findViewById(R.id.page).setOnApplyWindowInsetsListener((vue, insets) -> {
            Insets bords = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.ime());
            vue.setPadding(bords.left, bords.top, bords.right, bords.bottom);
            return insets;
        });
        EditText email = findViewById(R.id.email);
        EditText motDePasse = findViewById(R.id.motDePasse);
        TextView message = findViewById(R.id.message);

        findViewById(R.id.changer).setOnClickListener(v -> {
            message.setText("");
            motDePasse.setText("");
            startActivity(new Intent(this, InscriptionActivity.class));
        });

        findViewById(R.id.valider).setOnClickListener(v -> {
            message.setText("");
            if (!Compte.valider(email, motDePasse)) return;

            String adresse = email.getText().toString().trim();
            String code = motDePasse.getText().toString();
            if (Compte.email == null) {
                message.setText(R.string.aucun_compte);
            } else if (Compte.email.equalsIgnoreCase(adresse) && Compte.motDePasse.equals(code)) {
                message.setText(getString(R.string.bienvenue, Compte.nom));
                motDePasse.setText("");
            } else {
                message.setText(R.string.incorrect);
            }
        });
    }
}
