.class public final Landroidx/picker/widget/f1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Integer;

.field public b:Ljava/lang/Integer;

.field public c:Ljava/lang/Integer;

.field public final d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/picker/widget/f1;->a:Ljava/lang/Integer;

    iput-object v0, p0, Landroidx/picker/widget/f1;->b:Ljava/lang/Integer;

    iput-object v0, p0, Landroidx/picker/widget/f1;->c:Ljava/lang/Integer;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/picker/widget/f1;->d:Ljava/util/ArrayList;

    return-void
.end method
