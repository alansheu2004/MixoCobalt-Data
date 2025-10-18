library(ncdf4)

ncin <- nc_open("data/iron_dep2/20040101.ocean_cobalt_tracers_daily.nc")

read_tracer <- function(nc, name) {
  return(apply(ncvar_get(ncin, name)[2:3, 2:3,,], c(3,4), mean))
}

psi <- as.vector(read_tracer(ncin, "psi_mx"))
jprod_auto <- as.vector(read_tracer(ncin, "jprod_nmx_auto_spec"))
jprod_hetero <- as.vector(read_tracer(ncin, "jprod_nmx_hetero_spec"))
prod_spec <- as.numeric(jprod_auto > jprod_hetero)
no3 <- as.vector(read_tracer(ncin, "no3_raw"))
prey <- as.vector(0.25*read_tracer(ncin, "nsm") + 1*read_tracer(ncin, "nbact"))
irr <- as.vector(read_tracer(ncin, "irr_mix"))

data <- data.frame(
  psi = psi,
  prod_spec = prod_spec,
  no3 = no3,
  prey = prey,
  irr = irr
)

model <- glm(formula = prod_spec ~ (no3+prey+irr)^2, family = "binomial", data=data)