.class public final Lk2/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx1/a;


# instance fields
.field public final e:Li2/d;

.field public final h:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lgi/k;->H()I

    new-instance v0, Li2/d;

    invoke-direct {v0, p1}, Li2/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lk2/g;->e:Li2/d;

    const-class p1, Ln2/a;

    const-class v0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Ln2/a;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ln2/a;->itemType()I

    move-result p1

    iput p1, p0, Lk2/g;->h:I

    return-void

    :cond_0
    const-string p1, "get wrong itemType using Builder class"

    invoke-static {p0, p1}, Lx1/b;->b(Lx1/a;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput p1, p0, Lk2/g;->h:I

    return-void
.end method


# virtual methods
.method public final getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SeslAppInfoDataHelper"

    return-object p0
.end method
