package ma.ensaf.calculatrice;

import android.app.Activity;
import android.graphics.Insets;
import android.os.Bundle;
import android.view.View;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import java.math.BigDecimal;
import java.math.MathContext;

public class MainActivity extends Activity {
    private TextView ecran, calcul;
    private String saisie = "0", premier = "", operation = "";
    private boolean resultat = false;

    @Override
    protected void onCreate(Bundle etat) {
        super.onCreate(etat);
        setContentView(R.layout.activity_main);
        findViewById(R.id.page).setOnApplyWindowInsetsListener((vue, insets) -> {
            Insets bords = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.ime());
            vue.setPadding(bords.left, bords.top, bords.right, bords.bottom);
            return insets;
        });
        ecran = findViewById(R.id.ecran);
        calcul = findViewById(R.id.calcul);
        Switch mode = findViewById(R.id.mode);
        mode.setOnCheckedChangeListener((bouton, actif) -> {
            int visibilite = actif ? View.VISIBLE : View.GONE;
            findViewById(R.id.science1).setVisibility(visibilite);
            findViewById(R.id.science2).setVisibility(visibilite);
        });

        // Chaque ligne du clavier contient des boutons.
        LinearLayout clavier = findViewById(R.id.clavier);
        for (int i = 0; i < clavier.getChildCount(); i++) {
            if (clavier.getChildAt(i) instanceof LinearLayout ligne) {
                for (int j = 0; j < ligne.getChildCount(); j++) {
                    Button touche = (Button) ligne.getChildAt(j);
                    touche.setOnClickListener(v -> appuyer(touche.getText().toString()));
                }
            }
        }
    }

    private double calculer(double a, String op, double b) {
        double angle = Math.toRadians(a);
        switch (op) {
            case "+": return a + b;
            case "−": return a - b;
            case "×": return a * b;
            case "÷": return a / b;
            case "xʸ": return Math.pow(a, b);
            case "√": return Math.sqrt(a);
            case "x²": return a * a;
            case "log": return Math.log10(a);
            case "ln": return Math.log(a);
            case "sin": return a % 180 == 0 ? 0 : Math.sin(angle);
            case "cos": return Math.abs(a % 180) == 90 ? 0 : Math.cos(angle);
            case "tan": return Math.abs(a % 180) == 90 ? Double.NaN : Math.tan(angle);
            default: return Double.NaN;
        }
    }

    private String formater(double valeur) {
        if (!Double.isFinite(valeur)) return "Erreur";
        // Limiter les décimales dues aux approximations des doubles.
        BigDecimal nombre = BigDecimal.valueOf(valeur).round(new MathContext(12)).stripTrailingZeros();
        if (Math.abs(valeur) >= 1e12 || Math.abs(valeur) < 1e-8) return nombre.toString();
        return nombre.toPlainString();
    }

    private void terminer(String valeur, String ligne) {
        saisie = valeur;
        premier = "";
        operation = "";
        resultat = true;
        ecran.setText(saisie);
        calcul.setText(ligne);
    }

    private void appuyer(String touche) {
        if (touche.equals("C")) {
            terminer("0", "");
        } else if ("0123456789.".contains(touche)) {
            if (resultat) saisie = "";
            if (saisie.length() >= 12 || (touche.equals(".") && saisie.contains("."))) return;
            if (touche.equals(".") && saisie.isEmpty()) saisie = "0";
            if (!touche.equals(".") && saisie.equals("0")) saisie = "";
            saisie += touche;
            resultat = false;
            if (operation.isEmpty()) calcul.setText("");
        } else if (saisie.equals("Erreur")) {
            return;
        } else if (touche.equals("⌫")) {
            if (resultat || saisie.length() <= 1) saisie = "0";
            else saisie = saisie.substring(0, saisie.length() - 1);
            if (saisie.equals("-")) saisie = "0";
            resultat = false;
            if (operation.isEmpty()) calcul.setText("");
        } else if ("+−×÷xʸ".contains(touche)) {
            if (operation.isEmpty()) premier = saisie;
            else if (!saisie.isEmpty()) {
                premier = formater(calculer(Double.parseDouble(premier), operation, Double.parseDouble(saisie)));
                if (premier.equals("Erreur")) {
                    terminer("Erreur", "");
                    return;
                }
            }
            operation = touche;
            calcul.setText(premier + " " + operation);
            saisie = "";
            resultat = false;
        } else if (saisie.isEmpty()) {
            return;
        } else if (touche.equals("=")) {
            if (operation.isEmpty()) return;
            double valeur = calculer(Double.parseDouble(premier), operation, Double.parseDouble(saisie));
            terminer(formater(valeur), premier + " " + operation + " " + saisie + " =");
        } else if (touche.equals("±")) {
            saisie = formater(-Double.parseDouble(saisie));
            if (operation.isEmpty()) calcul.setText("");
        } else {
            String valeur = formater(calculer(Double.parseDouble(saisie), touche, 0));
            if (operation.isEmpty() || valeur.equals("Erreur")) terminer(valeur, touche + "(" + saisie + ")");
            else {
                saisie = valeur;
                resultat = true;
            }
        }
        ecran.setText(saisie.isEmpty() ? premier : saisie);
    }
}
