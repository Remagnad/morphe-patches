.class public final Laa/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Laa/g;


# direct methods
.method public constructor <init>(Laa/g;)V
    .locals 0

    iput-object p1, p0, Laa/e;->a:Laa/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Laa/e;->a:Laa/g;

    iget-object p0, p0, Laa/g;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/EditText;

    return-object p0
.end method
