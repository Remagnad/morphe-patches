.class public abstract Lth/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lth/a;

.field public static final b:Lth/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lth/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lth/a;-><init>(I)V

    sput-object v0, Lth/b;->a:Lth/a;

    new-instance v0, Lth/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lth/a;-><init>(I)V

    sput-object v0, Lth/b;->b:Lth/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p0, "key_template_id"

    const-string v0, ""

    .line 3
    invoke-virtual {p1, p0, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method
