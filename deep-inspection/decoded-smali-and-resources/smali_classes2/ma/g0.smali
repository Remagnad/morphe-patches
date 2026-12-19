.class public final Lma/g0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# static fields
.field public static final e:Lma/g0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lma/g0;

    invoke-direct {v0}, Lma/g0;-><init>()V

    sput-object v0, Lma/g0;->e:Lma/g0;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lha/e;

    const-string p0, "it"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
