# Run from the repository root. Each script writes its usual figures.
source("scripts/yg_exp.R")
for (issue in c("govtsvc", "abort")) {
  assignment <- data[[paste0(issue, "_rand2")]]
  matched <- data[[if (issue == "govtsvc") "in.party1" else "in.party2"]]
  expected <- startsWith(assignment, "Democratic") == endsWith(data$pid7, "Democrat")
  valid <- complete.cases(data[[paste0(issue, "_candr")]], data[[paste0(issue, "r")]], matched)
  stopifnot(all(matched == expected), sum(valid) == if (issue == "govtsvc") 914 else 935)
}

source("scripts/approve.R")
stopifnot(
  nrow(send) == 1470, nrow(senr) == 1420, length(unique(sena$pollid)) == 1457,
  all(gpd$type %in% c("Governor", "President")), all(gpr$type %in% c("Governor", "President")),
  sum(gpd$type == "President") == 221, sum(gpr$type == "President") == 1235,
  all(is.na(gpd$cfscore[gpd$cfkey %in% "VAwarner2004"])),
  all(send$in.approve == send$dem.approve), all(senr$in.approve == senr$rep.approve)
)

source("scripts/cces_analysis.R")
stopifnot(
  sum(democratic) == 44, sum(republican) == 55,
  all(cces06$sen1.id[cces06$v1002 == "FL"] == 14651),
  all(cces06$sen2.id[cces06$v1002 == "NE"] == 40103),
  sum(is.na(cces06$pvote.sen1)) == 5526, sum(is.na(cces06$pvote.sen2)) == 5636,
  sum(is.na(cces06$cself.vote)) == 204,
  with(combp, all(sameside == ifelse(pid3 == "Republican", cvote.sen2 < cself.vote,
                                    cvote.sen2 > cself.vote), na.rm = TRUE)),
  with(combp, all(samesidep == ifelse(pid3 == "Republican", pvote.sen2 < self.vote,
                                     pvote.sen2 > self.vote), na.rm = TRUE)),
  with(combp, all(sen2.inparty + outparty == 1, na.rm = TRUE))
)
stopifnot(
  cor(cces06$cvote.sen1, cces06$sen1.dw1, use = "complete.obs") < 0,
  cor(cces06$cvote.sen2, cces06$sen2.dw1, use = "complete.obs") < 0
)
message("Replication checks passed.")
