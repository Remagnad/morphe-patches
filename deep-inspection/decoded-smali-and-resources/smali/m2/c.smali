.class public final Lm2/c;
.super Landroidx/picker/features/observable/e;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ln2/d;)V
    .locals 1

    const-string v0, "base"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/picker/features/observable/e;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(Lbn/o;)Ljava/lang/Object;
    .locals 1

    const-string v0, "prop"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    check-cast p0, Ln2/d;

    invoke-interface {p0}, Ln2/d;->g()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final b(Lbn/o;Ljava/lang/Object;)V
    .locals 1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    const-string v0, "prop"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    check-cast p0, Ln2/d;

    invoke-interface {p0, p2}, Ln2/d;->a(Z)V

    return-void
.end method
