.class public final synthetic Laa/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

.field public final synthetic h:Ly9/b;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;Ly9/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laa/b;->e:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iput-object p2, p0, Laa/b;->h:Ly9/b;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    const-string p2, "$inputViewModel"

    iget-object p3, p0, Laa/b;->e:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    invoke-static {p3, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$sipController"

    iget-object p0, p0, Laa/b;->h:Ly9/b;

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Li9/c;->e:Li9/c;

    const-string v0, "301"

    const-string v1, "SIP_ENTER"

    invoke-virtual {p2, v0, v1}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move p2, v0

    :goto_1
    if-nez p2, :cond_2

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const-string p2, "textView.text"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/2addr p1, v0

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->c()V

    invoke-virtual {p0, v0}, Ly9/b;->a(Z)V

    :cond_2
    return v0
.end method
