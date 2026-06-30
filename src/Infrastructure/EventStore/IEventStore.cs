using Domain.Events;

namespace Infrastructure.EventStore;

public interface IEventStore
{
    Task AppendAsync(string aggregateId, IEnumerable<IDomainEvent> events, CancellationToken ct = default);
    Task<IEnumerable<IDomainEvent>> LoadAsync(string aggregateId, CancellationToken ct = default);
}