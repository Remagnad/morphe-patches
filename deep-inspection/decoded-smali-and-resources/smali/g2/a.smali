.class public final enum Lg2/a;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Le2/e;


# static fields
.field public static final enum e:Lg2/a;

.field public static final synthetic h:[Lg2/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lg2/a;

    invoke-direct {v0}, Lg2/a;-><init>()V

    sput-object v0, Lg2/a;->e:Lg2/a;

    const/4 v1, 0x1

    new-array v1, v1, [Lg2/a;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sput-object v1, Lg2/a;->h:[Lg2/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const-string v0, "Icon"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lg2/a;
    .locals 1

    const-class v0, Lg2/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lg2/a;

    return-object p0
.end method

.method public static values()[Lg2/a;
    .locals 1

    sget-object v0, Lg2/a;->h:[Lg2/a;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lg2/a;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 0

    const p0, 0x7f0d0114

    return p0
.end method

.method public final b()Ljava/lang/Class;
    .locals 0

    const-class p0, Landroidx/picker/features/composable/icon/ComposableIconViewHolder;

    return-object p0
.end method
