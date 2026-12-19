.class public final synthetic Lui/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lui/h;

.field public final synthetic h:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lui/h;Ljava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lui/c;->e:Lui/h;

    iput-object p2, p0, Lui/c;->h:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    iget-object v0, p0, Lui/c;->e:Lui/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lui/c;->h:Ljava/util/List;

    invoke-static {v0, p0, p1}, Lk9/c;->Y0(Lui/h;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
