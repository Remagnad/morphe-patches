.class public final Ltk/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:F

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Landroid/content/Intent;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Ltk/d;->d:Ljava/lang/String;

    iput-object v0, p0, Ltk/d;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Ltk/d;->f:Landroid/content/Intent;

    iput-object p1, p0, Ltk/d;->a:Ljava/lang/String;

    iput-object p2, p0, Ltk/d;->b:Ljava/lang/String;

    iput p3, p0, Ltk/d;->c:F

    return-void
.end method
