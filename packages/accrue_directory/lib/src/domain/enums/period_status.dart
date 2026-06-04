enum PeriodStatus implements Comparable<PeriodStatus> {
  open('OPEN'),
  adjustment('ADJUSTMENT'),
  locked('LOCKED'),
  closed('CLOSED');

  const PeriodStatus(this.name);
  final String name;

  @override
  int compareTo(PeriodStatus other) {
    return name.compareTo(other.name);
  }
}
