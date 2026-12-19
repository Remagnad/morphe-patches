.class public final La7/j;
.super Lr6/n;
.source "SourceFile"


# instance fields
.field public final synthetic e:La7/l;


# direct methods
.method public constructor <init>(La7/l;)V
    .locals 0

    iput-object p1, p0, La7/j;->e:La7/l;

    invoke-direct {p0}, Lr6/n;-><init>()V

    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    iget-object p0, p0, La7/j;->e:La7/l;

    invoke-virtual {p0}, La7/l;->b()La7/m;

    move-result-object p0

    invoke-virtual {p0}, La7/m;->a()V

    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    iget-object p0, p0, La7/j;->e:La7/l;

    invoke-virtual {p0}, La7/l;->b()La7/m;

    move-result-object p0

    invoke-virtual {p0}, La7/m;->b()V

    return-void
.end method
