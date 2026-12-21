.class public final enum Lcom/freebuff/screenagent/ConfirmCard$Decision;
.super Ljava/lang/Enum;
.source "ConfirmCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/ConfirmCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Decision"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/freebuff/screenagent/ConfirmCard$Decision;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/freebuff/screenagent/ConfirmCard$Decision;

.field public static final enum APPROVE:Lcom/freebuff/screenagent/ConfirmCard$Decision;

.field public static final enum DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

.field public static final enum STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;


# direct methods
.method private static synthetic $values()[Lcom/freebuff/screenagent/ConfirmCard$Decision;
    .locals 3

    .line 17
    sget-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->APPROVE:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    sget-object v1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    sget-object v2, Lcom/freebuff/screenagent/ConfirmCard$Decision;->STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    filled-new-array {v0, v1, v2}, [Lcom/freebuff/screenagent/ConfirmCard$Decision;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;

    const-string v1, "APPROVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/freebuff/screenagent/ConfirmCard$Decision;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->APPROVE:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    new-instance v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;

    const-string v1, "DENY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/freebuff/screenagent/ConfirmCard$Decision;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    new-instance v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;

    const-string v1, "STOP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/freebuff/screenagent/ConfirmCard$Decision;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-static {}, Lcom/freebuff/screenagent/ConfirmCard$Decision;->$values()[Lcom/freebuff/screenagent/ConfirmCard$Decision;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->$VALUES:[Lcom/freebuff/screenagent/ConfirmCard$Decision;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/freebuff/screenagent/ConfirmCard$Decision;
    .locals 1

    .line 17
    const-class v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/freebuff/screenagent/ConfirmCard$Decision;

    return-object p0
.end method

.method public static values()[Lcom/freebuff/screenagent/ConfirmCard$Decision;
    .locals 1

    .line 17
    sget-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->$VALUES:[Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-virtual {v0}, [Lcom/freebuff/screenagent/ConfirmCard$Decision;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/freebuff/screenagent/ConfirmCard$Decision;

    return-object v0
.end method
