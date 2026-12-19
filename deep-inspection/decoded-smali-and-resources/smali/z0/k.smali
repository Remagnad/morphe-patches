.class public Lz0/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lz0/j;

    invoke-direct {v0, p0}, Lz0/j;-><init>(Lz0/k;)V

    iput-object v0, p0, Lz0/k;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/view/accessibility/AccessibilityNodeProvider;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, Lz0/k;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(I)Lz0/g;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public b(I)Lz0/g;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public c(IILandroid/os/Bundle;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
