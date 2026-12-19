.class final Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->repeatOnUpdate$default(Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;Lum/c;Lum/c;ILjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;

    invoke-direct {v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lum/c;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;->invoke(Lum/c;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    .line 1
    const-string p0, "it"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
