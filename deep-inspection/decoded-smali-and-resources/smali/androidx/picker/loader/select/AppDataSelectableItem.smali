.class public Landroidx/picker/loader/select/AppDataSelectableItem;
.super Landroidx/picker/loader/select/SelectableItem;
.source "SourceFile"


# instance fields
.field private final mutableState:Lm2/c;


# direct methods
.method private constructor <init>(Lm2/c;Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lm2/c;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    .line 2
    invoke-direct {p0, p1, p2}, Landroidx/picker/loader/select/SelectableItem;-><init>(Landroidx/picker/features/observable/b;Lum/c;)V

    .line 3
    iput-object p1, p0, Landroidx/picker/loader/select/AppDataSelectableItem;->mutableState:Lm2/c;

    return-void
.end method

.method public synthetic constructor <init>(Lm2/c;Lum/c;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 1
    :cond_0
    invoke-direct {p0, p1, p2}, Landroidx/picker/loader/select/AppDataSelectableItem;-><init>(Lm2/c;Lum/c;)V

    return-void
.end method

.method public constructor <init>(Ln2/d;Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ln2/d;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "appInfoData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onUpdated"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    new-instance v0, Lm2/c;

    invoke-direct {v0, p1}, Lm2/c;-><init>(Ln2/d;)V

    invoke-direct {p0, v0, p2}, Landroidx/picker/loader/select/AppDataSelectableItem;-><init>(Lm2/c;Lum/c;)V

    return-void
.end method


# virtual methods
.method public final updateBase(Ln2/d;)V
    .locals 1

    const-string v0, "appInfoData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/picker/loader/select/AppDataSelectableItem;->mutableState:Lm2/c;

    iput-object p1, p0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    return-void
.end method
