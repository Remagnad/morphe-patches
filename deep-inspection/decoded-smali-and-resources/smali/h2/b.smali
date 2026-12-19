.class public final enum Lh2/b;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Le2/e;


# static fields
.field public static final enum i:Lh2/b;

.field public static final enum j:Lh2/b;

.field public static final synthetic k:[Lh2/b;


# instance fields
.field public final e:I

.field public final h:Ljava/lang/Class;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Lh2/b;

    const v1, 0x7f0d0115

    const-class v2, Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;

    const-string v3, "Radio"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lh2/b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v0, Lh2/b;->i:Lh2/b;

    new-instance v1, Lh2/b;

    const v2, 0x7f0d0112

    const-class v3, Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;

    const-string v5, "CheckBox"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v3}, Lh2/b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v1, Lh2/b;->j:Lh2/b;

    const/4 v2, 0x2

    new-array v2, v2, [Lh2/b;

    aput-object v0, v2, v4

    aput-object v1, v2, v6

    sput-object v2, Lh2/b;->k:[Lh2/b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/Class;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lh2/b;->e:I

    iput-object p4, p0, Lh2/b;->h:Ljava/lang/Class;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lh2/b;
    .locals 1

    const-class v0, Lh2/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lh2/b;

    return-object p0
.end method

.method public static values()[Lh2/b;
    .locals 1

    sget-object v0, Lh2/b;->k:[Lh2/b;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lh2/b;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lh2/b;->e:I

    return p0
.end method

.method public final b()Ljava/lang/Class;
    .locals 0

    iget-object p0, p0, Lh2/b;->h:Ljava/lang/Class;

    return-object p0
.end method
