#' ghghaiti: Greenhouse gas fluxes from compost piles of human waste in Haiti
#' 
#' Fluxes of carbon dioxide, methane and nitrous oxide measured with static
#' flux chambers on compost piles of human waste at an ecological sanitation
#' composting site in Cap-Haïtien, Haiti, in August 2016. The measurements
#' compare a pile in a bin with a cement floor with a pile in a bin with a
#' soil floor, and the pile on the soil floor before and after its first
#' turning. Each row is one flux measurement at one position of a pile.
#' 
#' @format A tibble with 40 rows and 15 variables
#' \describe{
#'   \item{date}{Date the sample was collected.}
#'   \item{pile_type}{Stage of the compost pile at the time of measurement: "static" before the first turning or "turned" after it.}
#'   \item{bin_number}{Number of the compost bin the pile was built in.}
#'   \item{lining}{Floor of the bin the pile was built in: "lined" for a cement floor with a blocked overflow pipe, "unlined" for a soil floor.}
#'   \item{pile_number}{Number of the compost pile.}
#'   \item{position}{Position within the pile: A to D on a grid of four by three for static piles, H (high) or L (low) for turned piles.}
#'   \item{replicate}{Number of the replicate for that position.}
#'   \item{edges}{Number of pile edges at the measurement position: 0 for the centre of the pile, 1 for an edge and 2 for a corner.}
#'   \item{co2_flux}{Flux of carbon dioxide in µmol per square metre per second.}
#'   \item{ch4_flux}{Flux of methane in µmol per square metre per second.}
#'   \item{n2o_flux}{Flux of nitrous oxide in nmol per square metre per second.}
#'   \item{position_length}{Position along the length of the pile.}
#'   \item{position_width}{Position along the width of the pile.}
#'   \item{temp_6in}{Pile temperature 6 inches from the surface.}
#'   \item{temp_18in}{Pile temperature 18 inches from the surface.}
#' }
#' @source Ryals, R. (2019). Data for: Greenhouse gas fluxes from human waste
#'   management pathways in Haiti. Mendeley Data, V1.
#'   \doi{10.17632/s6jgw63dg6.1}. Collected by Rebecca Ryals, Gavin McNicol,
#'   Stephen Porder and Sasha Kramer at the composting site of Sustainable
#'   Organic Integrated Livelihoods (SOIL) in Cap-Haïtien, Haiti, and described
#'   in Ryals et al. (2019), Journal of Cleaner Production 226, 106-113,
#'   \doi{10.1016/j.jclepro.2019.04.079}.
"ghghaiti"
